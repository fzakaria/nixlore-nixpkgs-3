From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Thu, 21 Feb 2019 09:41:10 +0000
Message-ID: <20776.c465930850@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-465930850
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another datapoint: As of 18.09 63a09881b674e35a7e7a64951cd4b0f7e58be685 running just `kbuildsycoca5` (without clearing the cache) manually rebuilds the application launcher, but the call in userActivationScripts doesn't do the job.
