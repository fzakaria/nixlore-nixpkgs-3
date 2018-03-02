From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mopidy.enable = true; fails
Date: Fri, 02 Mar 2018 10:37:58 +0000
Message-ID: <36205.c369886522@nixpkgs.nixlore.dev>
In-Reply-To: <36205@nixpkgs.nixlore.dev>
References: <36205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36205#issuecomment-369886522
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens whenever gst-python and pygobject3 are exposed together. I could try backport it but I have to find how it was fixed in master first.
