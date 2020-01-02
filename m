From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_4: add patch for test timeouts
Date: Thu, 02 Jan 2020 21:43:58 +0000
Message-ID: <75773.c570362097@nixpkgs.nixlore.dev>
In-Reply-To: <75773@nixpkgs.nixlore.dev>
References: <75773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75773#issuecomment-570362097
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the patch only changes the timeout for the `ff-load-save` test, which we don't even run?!  Our gegl builds always fail in the `simple / backend-file` test.
