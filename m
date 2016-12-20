From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build NixOS image on master
Date: Tue, 20 Dec 2016 18:56:34 +0000
Message-ID: <21294.c268326484@nixpkgs.nixlore.dev>
In-Reply-To: <21294@nixpkgs.nixlore.dev>
References: <21294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21294#issuecomment-268326484
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found nested KVM to be rather buggy, it starts mysteriously failing depending on e.g. the kernel versions of the double-nested guest and the once-nested host.
