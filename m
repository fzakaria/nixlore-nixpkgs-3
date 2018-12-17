From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 22:38:14 +0000
Message-ID: <52379.c448025729@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-448025729
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  not sure if using unwrapped (or `tesseract.tesseract`) is better for the public interface

In the latest update I've settled for `tesseract.tesseractBase`.

I'm reasonably happy with what we have now. What do you think?
