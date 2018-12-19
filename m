From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: create shared libraries, fix version reported in aom.pc
Date: Wed, 19 Dec 2018 01:11:00 +0000
Message-ID: <52443.c448432118@nixpkgs.nixlore.dev>
In-Reply-To: <52443@nixpkgs.nixlore.dev>
References: <52443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52443#issuecomment-448432118
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, appreciate the cleanup-- I admit I was a little frustrated with how it was possible such a mess (GAH hehe) by the time I submitted this :innocent: .

Doesn't really matter, but perhaps dummyGit should be created with whatever helper function we have for such (`writeScriptBin`?) and added to nativeBuildInputs -- so as to further simplify? If that doesn't seem worthwhile, I'm good with this without the change so however you'd like :).

(or just let me know)

Thanks!
