From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: init at 0.4.390
Date: Mon, 02 May 2016 06:01:06 +0000
Message-ID: <15150.c216111791@nixpkgs.nixlore.dev>
In-Reply-To: <15150@nixpkgs.nixlore.dev>
References: <15150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15150#issuecomment-216111791
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check that the executable does not hard-code `/usr/bin`? If it does, it may need patching.
