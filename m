From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update qemu (build without stack protection)
Date: Sun, 25 Sep 2016 15:45:44 +0000
Message-ID: <18954.c249428898@nixpkgs.nixlore.dev>
In-Reply-To: <18954@nixpkgs.nixlore.dev>
References: <18954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18954#issuecomment-249428898
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardeningDisable = [ "stackprotector" ]`
