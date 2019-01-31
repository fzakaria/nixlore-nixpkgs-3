From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium vaapi support
Date: Thu, 31 Jan 2019 11:32:34 +0000
Message-ID: <21481.c459312024@nixpkgs.nixlore.dev>
In-Reply-To: <21481@nixpkgs.nixlore.dev>
References: <21481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21481#issuecomment-459312024
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main thing with this patch is that it only applies to the chrome version it's for, and it's hard to test it working correctly (5 hours of compiling and then video playback will use less battery maybe?). Since ubuntu includes it by default that should be an okay thing to do.
