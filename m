From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Tue, 08 May 2018 05:53:32 +0000
Message-ID: <39514.c387292730@nixpkgs.nixlore.dev>
In-Reply-To: <39514@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#issuecomment-387292730
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never seen the usage of `dependency ? null` before. I left them in because I was unsure: since most of them hint at libraries with the same name, shouldn't the `? null` just be omitted? After all, libraries can be overridden, right?
