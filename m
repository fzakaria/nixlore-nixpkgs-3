From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons display in Inkscape, causes crash on opening dialogs
Date: Fri, 06 Sep 2019 23:12:36 +0000
Message-ID: <68185.c529042746@nixpkgs.nixlore.dev>
In-Reply-To: <68185@nixpkgs.nixlore.dev>
References: <68185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68185#issuecomment-529042746
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien That worked! I added `strictDeps = false` to the overlay and all the icons show up, and dialogs work. I tried looking up docs on `strictDeps` but I couldn't find much about it, what does it do exactly?
