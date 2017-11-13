From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Use localkube
Date: Mon, 13 Nov 2017 22:33:50 +0000
Message-ID: <31621.c344081903@nixpkgs.nixlore.dev>
In-Reply-To: <31621@nixpkgs.nixlore.dev>
References: <31621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31621#issuecomment-344081903
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works perfectly fine.

```
$ rm -rf ~/.minikube
$ minikube start
Starting local Kubernetes v1.8.0+54e1cc9df cluster...
Starting VM...
Downloading Minikube ISO
 140.01 MB / 140.01 MB [============================================] 100.00% 0s
Getting VM IP address...
Moving files into cluster...
Setting up certs...
Connecting to cluster...
Setting up kubeconfig...
Starting cluster components...
Kubectl is now configured to use the cluster.
```
