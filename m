From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Thu, 22 Jun 2017 19:54:45 +0000
Message-ID: <26580.c310485033@nixpkgs.nixlore.dev>
In-Reply-To: <26580@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#issuecomment-310485033
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the non-gpu version had been updated to 0.9.0.  Added an update of the combined to 0.9.0.  Not sure why the travis failed on the prior.  Some sort of error about the python *dogpile cache* module.  Suspect it may have have been some (hopefully transient) issue with the travis system/scripts.
