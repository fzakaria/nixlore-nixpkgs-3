From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes control-plane-online won't start... again
Date: Thu, 02 May 2019 16:32:46 +0000
Message-ID: <60687.c488741922@nixpkgs.nixlore.dev>
In-Reply-To: <60687@nixpkgs.nixlore.dev>
References: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687#issuecomment-488741922
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the cross-node dependency scares me a little, and I'm not sure that the kubelets should really have such a hard dependency there... Maybe we should just wait for the control plane explicitly in the tests.
