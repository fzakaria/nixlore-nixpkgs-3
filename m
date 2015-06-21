From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Sun, 21 Jun 2015 14:59:35 +0000
Message-ID: <8431.c113911522@nixpkgs.nixlore.dev>
In-Reply-To: <8431@nixpkgs.nixlore.dev>
References: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431#issuecomment-113911522
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've just realised that on `NixOS 15.06pre62649.f93a8ee` I can still curl that URL fine but on `NixOS 15.06pre64030.e1af50c` I no longer can but I can still curl other HTTPS endpoints fine.
