From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto service default config is insecure
Date: Thu, 28 Oct 2021 08:34:18 +0000
Message-ID: <27130.c953628689@nixpkgs.nixlore.dev>
In-Reply-To: <27130@nixpkgs.nixlore.dev>
References: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130#issuecomment-953628689
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the next release will have a rewritten mosquitto module (#121888) that defaults to checking passwords and not allowing anonymous logins. #142765 additionally allows omitting password checks once merged, but will still default to checking passwords.
