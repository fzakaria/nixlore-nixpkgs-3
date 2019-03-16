From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_receiver: remove old versions
Date: Sat, 16 Mar 2019 01:04:35 +0000
Message-ID: <57394.c473484244@nixpkgs.nixlore.dev>
In-Reply-To: <57394@nixpkgs.nixlore.dev>
References: <57394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57394#issuecomment-473484244
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil fixed. All previously used attribute names for older citrix versions now break with a proper error message. All currently deprecated attribute names should be removed before 19.09 then.
