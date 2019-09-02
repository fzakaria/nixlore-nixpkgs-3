From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 17:29:41 +0000
Message-ID: <67893.c527210862@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527210862
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the comment - LD_LIBRARY_PATH can be harmful when the driver itself is broken (in this example API drivers) and provides replacements for system libraries. This is out of scope - NVIDIA drivers are clear in that regard.

Sorry I missed this, yes the NVidia drivers seem fine. But I still wouldn't want to undo the work that went into getting rid of LD_LIBRARY_PATH because of one case (CUDA) and which only affects a fraction of people.
