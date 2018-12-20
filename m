From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: Add options to specify trusted root certificate and enable image trust management
Date: Thu, 20 Dec 2018 21:34:12 +0000
Message-ID: <52593.c449142608@nixpkgs.nixlore.dev>
In-Reply-To: <52593@nixpkgs.nixlore.dev>
References: <52593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52593#issuecomment-449142608
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the resulting `ipxe.iso` with both a custom trusted root cert and an embedded script that used the `imgtrust` and `imgverify` commands from `IMAGE_TRUST_CMD ` by `dd`ing it to a usb and booting it. It appeared to work as expected.
