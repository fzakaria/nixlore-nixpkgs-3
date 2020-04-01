From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 01 Apr 2020 04:16:16 +0000
Message-ID: <83874.c607020292@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-607020292
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith ah sorry, here it is

```
result/
result/lib
result/lib/vk_swiftshader_icd.json
result/lib/libvulkan.so
result/lib/libEGL.so
result/lib/libGLESv2.so
result/lib/libvk_swiftshader.so
result/lib/libvulkan.so.1
```

`result/lib/vk_swiftshader_icd.json`
```
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "./libvk_swiftshader.so",
    "api_version": "1.0.5"
  }
}
```
