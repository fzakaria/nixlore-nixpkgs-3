From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi: Latest kernel grew larger (again) than U-Boot allows
Date: Wed, 30 Dec 2026 13:50:32 +0000
Message-ID: <300328.c8222988067@nixpkgs.nixlore.dev>
In-Reply-To: <300328@nixpkgs.nixlore.dev>
References: <300328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300328#issuecomment-8222988067
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as fixed: ubootRaspberryPi was bumped in e781bae4a48d.

Longer term, we should just move to EFI and avoid these load-address collisions.
