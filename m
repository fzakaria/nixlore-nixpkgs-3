From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn-emulator-git: init at unstable-2020-05-18
Date: Mon, 18 May 2020 15:46:54 +0000
Message-ID: <88069.c630269976@nixpkgs.nixlore.dev>
In-Reply-To: <88069@nixpkgs.nixlore.dev>
References: <88069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88069#issuecomment-630269976
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, apologies. This does not work, i forgot to enable the CMake flag to enable a system provided unicorn package in the project stated above. Project build fine as it was using unicorn from externals, so i thought this did the trick.
