From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Tue, 12 Jan 2016 17:54:21 +0000
Message-ID: <9005.c170992886@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-170992886
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After tinkering around and discovering the monkey patches... I don't think supporting a recent version of bundler is going to be simple.
However, we can use the bundler version `1.9.10`, which is the last one that works with our monkey patches, and would be a good version to replace `bundler_HEAD` with, which is anything but `HEAD` anyway.
