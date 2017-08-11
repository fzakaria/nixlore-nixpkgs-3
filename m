From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible missing (optional) dependency boto3/botocore
Date: Fri, 11 Aug 2017 20:50:41 +0000
Message-ID: <28171.c321915667@nixpkgs.nixlore.dev>
In-Reply-To: <28171@nixpkgs.nixlore.dev>
References: <28171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28171#issuecomment-321915667
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC there was an ansible bug where it would use the wrong python when executing modules. I think we had a patch in there for 1.9 but I don't know what happened with 2, since I stopped using it around then. Here's some context from back then: https://github.com/ansible/ansible/issues/13421
