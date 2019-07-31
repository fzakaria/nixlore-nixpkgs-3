From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Wed, 31 Jul 2019 18:34:37 +0000
Message-ID: <65619.c516968711@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#issuecomment-516968711
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut I was overly ambitious packaging this for `unix` since it requires FPU flags that glibc only has for x86. I've changed the platform.
