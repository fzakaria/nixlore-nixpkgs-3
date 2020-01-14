From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Tue, 14 Jan 2020 09:17:35 +0000
Message-ID: <68628.c574078801@nixpkgs.nixlore.dev>
In-Reply-To: <68628@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#issuecomment-574078801
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can not be merged as is. 
With Latest `pyproj` mapproxy breaks.
details here: 
https://github.com/mapproxy/mapproxy/issues/417

So we might need to add pyproj version - 1.9.6, With this version Mapproxy works.
@CMCDragonkai @FRidh
