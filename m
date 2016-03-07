From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium causes lots of audit messages in dmesg
Date: Mon, 07 Mar 2016 13:58:07 +0000
Message-ID: <13710.c193257143@nixpkgs.nixlore.dev>
In-Reply-To: <13710@nixpkgs.nixlore.dev>
References: <13710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13710#issuecomment-193257143
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought disabling the audit service would suppress these messages `systemctl stop audit` but they still appear. Also tried `auditctl -e 0` but without effect.
