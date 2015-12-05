From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pokerth: init at 1.1.1
Date: Sat, 05 Dec 2015 16:55:16 +0000
Message-ID: <11482.c162223108@nixpkgs.nixlore.dev>
In-Reply-To: <11482@nixpkgs.nixlore.dev>
References: <11482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11482#issuecomment-162223108
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that it doesn't find the boost libs. I'm not sure how to solve this. The `qmake` part works by now.
