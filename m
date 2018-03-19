From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Mon, 19 Mar 2018 10:50:54 +0000
Message-ID: <36865.c374171990@nixpkgs.nixlore.dev>
In-Reply-To: <36865@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#issuecomment-374171990
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the bigger problem would be, if someone has changed dataDir from default.

They also need to have enabled persistence which is off by default for it to be a problem. How has stuff like this been handled in the past?
