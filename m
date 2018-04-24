From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine is badly broken
Date: Tue, 24 Apr 2018 18:04:52 +0000
Message-ID: <39409.c384026619@nixpkgs.nixlore.dev>
In-Reply-To: <39409@nixpkgs.nixlore.dev>
References: <39409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39409#issuecomment-384026619
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently upgraded to GStreamer 1.14. I bet that clementine is broken for that. Can you open an issue in their repo? We can probably add (another) legacy gstreamer but it's really something that Clementine should handle (with an official release, hopefully).

Also helpful to know the last .git-revision that worked for you.
