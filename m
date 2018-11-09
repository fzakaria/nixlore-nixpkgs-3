From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Fri, 09 Nov 2018 00:47:43 +0000
Message-ID: <49676.c437209897@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437209897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jethrokuan what @FRidh wanted to say is that `tensorflow` isn't needed as propagated build input. It's optional (as I mentioned), if you need it, you can add this to your python environment as well.

Sorry, I didn't think of this, that was clearly my mistake!
Regarding the Python3 issue, I'll have a deeper look into this tomorrow ok? :)
