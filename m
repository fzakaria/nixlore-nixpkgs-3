From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: init at 1.2.14
Date: Sun, 05 Nov 2017 04:11:48 +0000
Message-ID: <28873.c341947868@nixpkgs.nixlore.dev>
In-Reply-To: <28873@nixpkgs.nixlore.dev>
References: <28873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28873#issuecomment-341947868
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have forgotten that it is not linked by default, but I and others configure `environment.pathsToLink = [ "/" ];` and would like to have a neat tree of files in this case too. AFAIK the purpose of the more restricted default is to save some spaces or inodes.
