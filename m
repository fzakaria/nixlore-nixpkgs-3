From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Fri, 11 Dec 2015 10:55:56 +0000
Message-ID: <11491.c163908309@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-163908309
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, one could argue that it is a regression that the vp8enc element starves the audio element in 1.6 and not nearly as much in 1.4. But that's insignificant, IMHO. I think we should merge and then fix Cheese (make it find the proper preset file).

Possibly gstreamer will provide a better default config in the future: https://bugzilla.gnome.org/show_bug.cgi?id=759141#c8.
