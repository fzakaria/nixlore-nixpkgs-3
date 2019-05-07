From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imread: 0.6 -> 0.7.0
Date: Tue, 07 May 2019 06:18:48 +0000
Message-ID: <61033.c489923998@nixpkgs.nixlore.dev>
In-Reply-To: <61033@nixpkgs.nixlore.dev>
References: <61033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61033#issuecomment-489923998
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages so far rarely shadowed native dependencies, so this should be fine imho and is commonly used. It also makes overriding dependencies easier.
