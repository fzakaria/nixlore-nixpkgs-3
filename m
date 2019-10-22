From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.43.0 -> 1.44.6, fixes CVE-2019-1010238
Date: Tue, 22 Oct 2019 12:25:08 +0000
Message-ID: <71571.c544936818@nixpkgs.nixlore.dev>
In-Reply-To: <71571@nixpkgs.nixlore.dev>
References: <71571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71571#issuecomment-544936818
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on ideally not having pygtk being vulnerable. I can try to patch that part up in a few hours but Id be a but worried that this could lead a but deeper than just this particular commit. From cursory glances yesterday it looked they like have been ditching a few things.
