From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: init at 2.0.0
Date: Sun, 19 Jul 2020 17:20:47 +0000
Message-ID: <76960.c660678988@nixpkgs.nixlore.dev>
In-Reply-To: <76960@nixpkgs.nixlore.dev>
References: <76960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76960#issuecomment-660678988
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/75i11wafs8kmbkr5impv8p58xdzfhf4a-hal-hardware-analyzer-2.0.0.drv' failed with exit code 1; last 10 log lines:

  -- Generating done
  CMake Warning:
    Manually-specified variables were not used by the project:

      BUILD_TESTING
      CMAKE_EXPORT_NO_PACKAGE_REGISTRY


  CMake Generate step failed.  Build files cannot be regenerated correctly.
cannot build derivation '/nix/store/4fijvh0syl5222x9mabfxp9v14mdhb7m-env.drv': 1 dependencies couldn't be built
```
