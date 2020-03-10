From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: Add toINI option for duplicate keys
Date: Tue, 10 Mar 2020 14:12:21 +0000
Message-ID: <82208.r371983832@nixpkgs.nixlore.dev>
In-Reply-To: <82208@nixpkgs.nixlore.dev>
References: <82208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82208#pullrequestreview-371983832
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Usually boolean arguments are a code smell, but I looked very hard and couldn’t find a more option that’s still useful. And it looks like a regular enough occurrence to me to support it.

Reviewed-by: Profpatsch <Profpatsch@users.noreply.github.com>
