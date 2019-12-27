From: "AtkinsChang" <AtkinsChang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minikube: 1.2.0 -> 1.6.2
Date: Fri, 27 Dec 2019 10:01:18 +0000
Message-ID: <66578.c569236611@nixpkgs.nixlore.dev>
In-Reply-To: <66578@nixpkgs.nixlore.dev>
References: <66578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66578#issuecomment-569236611
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 
because this pr keep pending since Aug 2019 and I have rebased this three times

virtualbox driver works well but kvm driver is not working because of `libvirt` bug related to `ebtables`
I may submit another pr to fix `libvirt` this weekend
