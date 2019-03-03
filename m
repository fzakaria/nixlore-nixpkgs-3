From: "daveman1010221" <daveman1010221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: don't build with kernel 4.14
Date: Sun, 03 Mar 2019 04:19:49 +0000
Message-ID: <36802.c468986950@nixpkgs.nixlore.dev>
In-Reply-To: <36802@nixpkgs.nixlore.dev>
References: <36802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36802#issuecomment-468986950
X-GitHub-Login: daveman1010221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to “unstable”, found the file download. Now compilation fails: error: ‘struct vm_fault’ has no member named ‘virtual address’.
