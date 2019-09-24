From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Tue, 24 Sep 2019 12:50:57 +0000
Message-ID: <68608.c534543402@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-534543402
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launching flatpaks from gnome-shell doesn't work with inherited capabilities either. We probably need to drop 3fa3005298a55f61fa71b56af6d7134ec178ed33 and tackle it in another PR tbh.
