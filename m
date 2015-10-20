From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] linux/make-bootstrap-tools: Add support for a real XZ and HTTPS in curl
Date: Tue, 20 Oct 2015 19:22:53 +0000
Message-ID: <8081.c149674598@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081#issuecomment-149674598
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. perl-cross tarballs are only available over HTTPS on github. (My long-term plan is to build a small cross-system with nix, boot it in Qemu and native compile from there.)
