From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Thu, 16 Aug 2018 22:00:16 +0000
Message-ID: <45083.c413697708@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413697708
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW they do have a sysusers.d file which could be used to check which users are necessary: https://github.com/systemd/systemd/blob/e97b7b5a9c6d76964e3b9d8947ab6ccb30104e0e/sysusers.d/basic.conf.in
