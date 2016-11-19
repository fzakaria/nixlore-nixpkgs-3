From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Franz will not start with grsec
Date: Sat, 19 Nov 2016 12:25:48 +0000
Message-ID: <20539.c261710997@nixpkgs.nixlore.dev>
In-Reply-To: <20539@nixpkgs.nixlore.dev>
References: <20539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20539#issuecomment-261710997
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate, pretty much all programs that rely on executing code generated at runtime are at risk for triggering a PaX exception, unless carefully coded.
