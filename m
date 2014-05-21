From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add package for Ansible 1.6.1
Date: Wed, 21 May 2014 13:01:15 +0000
Message-ID: <2711.c43750752@nixpkgs.nixlore.dev>
In-Reply-To: <2711@nixpkgs.nixlore.dev>
References: <2711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2711#issuecomment-43750752
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the modules in share/ansible are executed on the remote host so we shouldn't wrap them. I had to modify python-modules/generic to allow for this. Is there a better approach?
