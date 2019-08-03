From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pyqt5: upgrade and solve qml issue
Date: Sat, 03 Aug 2019 12:55:23 +0000
Message-ID: <65836.c517922680@nixpkgs.nixlore.dev>
In-Reply-To: <65836@nixpkgs.nixlore.dev>
References: <65836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65836#issuecomment-517922680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great news that this is finally figured out :tada: 
I built and ran qutebrowser successfully, so that's good
I am wondering if adding the target dependencies to nativeBuildInputs really is the right thing, it detected qml just fine before, so what broke it?
