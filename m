From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.15.0 -> 5.16.0
Date: Fri, 27 Apr 2018 09:09:13 +0000
Message-ID: <39542.c384912803@nixpkgs.nixlore.dev>
In-Reply-To: <39542@nixpkgs.nixlore.dev>
References: <39542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39542#issuecomment-384912803
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work for me locally:
```
A JavaScript error occurred in the main process                                                                                                                                                                    
Uncaught Exception:                                                                                                                                                                                                
Error: libssl.so.1.0.0: cannot open shared object file: No such file or directory                                                                                                                                  
    at process.module.(anonymous function) [as dlopen] (ELECTRON_ASAR.js:172:20)                                                                                                                                   
    at Object.Module._extensions..node (module.js:598:18)                                                                                                                                                          
    at Object.module.(anonymous function) [as .node] (ELECTRON_ASAR.js:186:18)                                                                                                                                     
    at Module.load (module.js:503:32)                                                                                                                                                                              
    at tryModuleLoad (module.js:466:12)                                                                                                                                                                            
    at Function.Module._load (module.js:458:3)                                                                                                                                                                     
    at Module.require (module.js:513:17)                                                                                                                                                                           
    at require (internal/module.js:11:18)                                                                                                                                                                          
    at Object.<anonymous> (/nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/share/insomnia/resources/app.asar/node_modules/insomnia-node-libcurl/lib/Easy.js:40:29)                                     
    at Object.<anonymous> (/nix/store/hlvbdzmys3ak3ymrjlfzbmpr7va19bab-insomnia-5.16.0/share/insomnia/resources/app.asar/node_modules/insomnia-node-libcurl/lib/Easy.js:280:3)           
```
