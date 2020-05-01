From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Fri, 01 May 2020 13:36:48 +0000
Message-ID: <83479.c622391452@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-622391452
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse No problem. 

Hmm tests were passing before, but it looks like etesync-dav was upgraded to 0.16.0 in the meantime (see #85061). I'll have a look and see if I can also uncomment the other test for the https redirect. 

EDIT: woops I had thought the https redirect would be in 0.16.0 but as I wrote about it'll be in the next release
