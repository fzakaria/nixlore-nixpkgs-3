From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.1 -> 1.17.3
Date: Thu, 23 Apr 2020 08:43:16 +0000
Message-ID: <85201.c618266841@nixpkgs.nixlore.dev>
In-Reply-To: <85201@nixpkgs.nixlore.dev>
References: <85201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85201#issuecomment-618266841
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we are sharing config between modules this seems necessary.

In addition to `cri-o` I suggest adding these to the podman team:

`nixos/cri-o`, `cri-tools`, `cni-plugins`

I'd prefer not to add any further packages or modules (unless they are _very_ relevant) as I'd be concerned that the team would become a generic containers/Docker/Kubernetes/etc group with lots of maintainers and packages and I think that would decrease its usefulness.
