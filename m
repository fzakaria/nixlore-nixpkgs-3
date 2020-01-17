From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 3.05.00 -> 4.1.1
Date: Fri, 17 Jan 2020 12:08:05 +0000
Message-ID: <77908.c575601114@nixpkgs.nixlore.dev>
In-Reply-To: <77908@nixpkgs.nixlore.dev>
References: <77908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77908#issuecomment-575601114
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auto-update logic failed here by updating v3 instead of v4.
Here's a fixed PR: https://github.com/NixOS/nixpkgs/pull/77913
