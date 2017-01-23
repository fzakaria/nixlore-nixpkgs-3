From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: accept developmentPrefix and send `pip` output to stderr
Date: Mon, 23 Jan 2017 18:02:00 +0000
Message-ID: <22015.c274566947@nixpkgs.nixlore.dev>
In-Reply-To: <22015@nixpkgs.nixlore.dev>
References: <22015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22015#issuecomment-274566947
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timbertson would you argue this feature is important enough to warrant a change in `buildPythonPackage` in `nixpkgs` that we basically will have to support, instead of passing a custom `shellHook` yourself?
