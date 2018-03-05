From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux headers with hard-coded version
Date: Mon, 05 Mar 2018 05:22:35 +0000
Message-ID: <36319.c370312954@nixpkgs.nixlore.dev>
In-Reply-To: <36319@nixpkgs.nixlore.dev>
References: <36319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36319#issuecomment-370312954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK:
 - if you're building a kernel module, you build against the particular kernel anyway;
 - if you're building userspace code, you most likely want _runtime_ fallbacks that work on much older kernels anyway (4.4 at the very least).
