From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use boost with python 3?
Date: Wed, 07 Oct 2020 14:36:29 +0000
Message-ID: <42791.c704980191@nixpkgs.nixlore.dev>
In-Reply-To: <42791@nixpkgs.nixlore.dev>
References: <42791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42791#issuecomment-704980191
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dsxmachina In my case, the package using Python (Ceph, using CMake) just hardcoded _not_ looking for the correct Python version. My patches fix that.

Which package fails for you?
