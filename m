From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nice to have: Zoom clickable links on NixOS
Date: Mon, 11 Feb 2019 20:26:06 +0000
Message-ID: <47799.c462481134@nixpkgs.nixlore.dev>
In-Reply-To: <47799@nixpkgs.nixlore.dev>
References: <47799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47799#issuecomment-462481134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try this on my own. Links from the Slack client open a website which redirects to a `zoommtg://` URL, Chrome asks me whether I want to use `xdg-open` to open it. Afterwards, Zoom boots up into that meeting, so I think this is fixed. Please comment if it's not the case.
