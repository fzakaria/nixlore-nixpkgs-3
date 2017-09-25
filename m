From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: 1.1.1 -> 1.4.0
Date: Mon, 25 Sep 2017 17:10:53 +0000
Message-ID: <29515.c331948573@nixpkgs.nixlore.dev>
In-Reply-To: <29515@nixpkgs.nixlore.dev>
References: <29515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29515#issuecomment-331948573
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python framework failures were casued by dynamically linked `protobuf`. How about restoring protobuf substitues?
