From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 15 Apr 2020 14:28:46 +0000
Message-ID: <76420.c614073445@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-614073445
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah yes, but how then do you use androidsdk the nix way? without `androidsdk_9_0` as above, i have to use android-studio to download the SDK and accept licenses, because it will default to `/home/[user]/Android/Sdk/tools/bin/sdkmanager`.  I was assuming per the instructions further up in this thread that it could be done with `ANDROID_HOME = "${androidsdk_9_0}/libexec/android-sdk";` while passing `android_sdk.accept_license = true;` to that package
