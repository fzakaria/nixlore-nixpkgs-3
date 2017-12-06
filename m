From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Wed, 06 Dec 2017 13:44:35 +0000
Message-ID: <31606.c349643434@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-349643434
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's somehow related to the GIC virtualization options that need to be set on that hardware: https://bugzilla.redhat.com/show_bug.cgi?id=1375571.
