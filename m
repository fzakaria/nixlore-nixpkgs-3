From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Mon, 25 Mar 2019 22:59:10 +0000
Message-ID: <58215.c476409491@nixpkgs.nixlore.dev>
In-Reply-To: <58215@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#issuecomment-476409491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks about right. We might want to fetch https://github.com/iputils/iputils/commit/c503834519d21973323980850431101f90e663ef to be able to use `docbook_xml_ns` but if it works, adding just a `TODO` comment to switch to it on next release should be enough.
