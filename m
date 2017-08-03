From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: 1.2.3 -> 1.3.1
Date: Thu, 03 Aug 2017 08:30:35 +0000
Message-ID: <27891.c319904143@nixpkgs.nixlore.dev>
In-Reply-To: <27891@nixpkgs.nixlore.dev>
References: <27891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27891#issuecomment-319904143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the expression takes an explicit list of gstreamer plugins in the "gst_plugins" parameter, I think you can remove "gst_all_1" from the expression.
