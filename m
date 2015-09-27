From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 27 Sep 2015 22:51:19 +0000
Message-ID: <10100.c143599764@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-143599764
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I think that storagedriver being mandatory is a good thing. What if docker decides to change default value? 

Rather we can pick a default value in the nixos option, and I don't even think that's a good idea.
