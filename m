From: "christian-marie" <christian-marie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Wed, 21 Aug 2019 06:53:28 +0000
Message-ID: <67079.c523323018@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-523323018
X-GitHub-Login: christian-marie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, if a builder set contains both KVM-capable and non-KVM-capable ones, the performance benefit of using the former is clear.

Yes, no argument there - I still want to use KVM where avaliable. I'm questioning if kvm in requiredSystemFeatures is needed for kvm support. I suspect oppourtunistic kvm use with a graceful fallback is possible. I'm probably missing something.
