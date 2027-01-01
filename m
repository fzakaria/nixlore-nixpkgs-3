From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.types.addCheck is broken
Date: Fri, 01 Jan 2027 16:21:14 +0000
Message-ID: <396021.c8285424497@nixpkgs.nixlore.dev>
In-Reply-To: <396021@nixpkgs.nixlore.dev>
References: <396021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396021#issuecomment-8285424497
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101162114.gwFIiLoDnuwck37aGPVqDfUPdLmbHBkKubharadMwXg@z>

edit: merging types, even just with themselves, now loses their checks more broadly.
while we could fix that, an open question would be how - merging so far is inconsistent in whether to do union semantics (e.g. enum items) or intersection (e.g. one has no type, the other does).
