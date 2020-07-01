From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_qemu_fails_building_EC2_AMI:_`CPU_model_=E2=80=98host?= =?utf-8?q?=E2=80=99_requires_KVM`?=
Date: Wed, 01 Jul 2020 20:51:11 +0000
Message-ID: <85394.c652640257@nixpkgs.nixlore.dev>
In-Reply-To: <85394@nixpkgs.nixlore.dev>
References: <85394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85394#issuecomment-652640257
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced the same issue and reverting was the only option that worked. The proposed solution in #83920 didn't work. Still getting the same error message.
