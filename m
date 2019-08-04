From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yder: 1.4.6 -> 1.4.7
Date: Sun, 04 Aug 2019 19:29:36 +0000
Message-ID: <65966.rc310400411@nixpkgs.nixlore.dev>
In-Reply-To: <65966.patch.77b4e4b75c6d@nixpkgs.nixlore.dev>
References: <65966@nixpkgs.nixlore.dev> <65966.patch.77b4e4b75c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65966#discussion_r310400411
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yder/fix-darwin.patch b/pkgs/development/libraries/yder/fix-darwin.patch
> @@ -1,159 +0,0 @@
> [...]
> -         endif ()
> - 
> -         set(TESTS yder_test)
> -@@ -186,7 +185,6 @@ if (BUILD_YDER_TESTING)
> -             target_include_directories(${t} PUBLIC ${TST_DIR})
> -             target_link_libraries(${t} PUBLIC ${LIBS})
> -             add_test(NAME ${t}
> --                    WORKING_DIRECTORY ${TST_DIR}

Looks like this line of my patch didn't make it upstream
