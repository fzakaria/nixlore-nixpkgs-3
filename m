From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Fri, 30 May 2025 14:37:20 +0000
Message-ID: <61575.c2922576629@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2922576629
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your initial comment that it would be good to have a split here, because with just pkgsStatic there's no way to capture intent.  Did the person building a static Python intend for it not to be able to load any native extensions? Sometimes the answer to that will be yes, and sometimes no.  My objections are mostly coming from the fact that the set is called pkgsStatic, and so making it deliberately not static seems broken to me.  If it was called pkgsSmall, that would be different.
