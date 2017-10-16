From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 08:43:16 +0000
Message-ID: <30434.c336820014@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336820014
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar No, I am not using sandboxing. Should I? 

I see now that `/tmp/.bazel` already exists, owned by nixbld4. I am wondering if the error was due to a race condition because I was using a multiprocess build. I'll try to delete the directory and re-run the build.
