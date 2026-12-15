From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Tue, 15 Dec 2026 01:58:50 +0000
Message-ID: <602453.c7720556040@nixpkgs.nixlore.dev>
In-Reply-To: <602453@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#issuecomment-7720556040
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm back with several news:

1. Retail BSP packages currently don't ship necessary binaries for QTEE-minkipc stack
2. There's non-zero chance that for example ASUS will stay on legacy QSEECOM driver
3. Critical kernel patches haven't been landed and even still in development (for example, TPM driver in qcom-next kernel is v2 while v5 !!! exists and posted), but initially I wanted to package userspace stack in advance
4. There's a chance that minkipc will be optional (standard TPM2 can be the primary *desktop* Linux support)

That said, PR goes to WIP
